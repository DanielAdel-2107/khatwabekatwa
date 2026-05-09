import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/constants/app_constants.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/widgets/custom_drop_down_button_form_field.dart';
import 'package:khatwabekatwa/core/widgets/custom_elevated_button.dart';
import 'package:khatwabekatwa/core/widgets/custom_text_form_field_with_title.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/view_models/cubit/complete_profile_cubit.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/view_models/cubit/complete_profile_state.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/views/widgets/location_picker.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/views/widgets/profile_image_picker.dart';

class CompletePatientProfileBody extends StatefulWidget {
  const CompletePatientProfileBody({super.key});

  @override
  State<CompletePatientProfileBody> createState() => _CompletePatientProfileBodyState();
}

class _CompletePatientProfileBodyState extends State<CompletePatientProfileBody> {
  final _ageController = TextEditingController();
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  final _isfController = TextEditingController();
  final _carbRatioController = TextEditingController();
  
  String? _selectedDiabetesType;
  String? _selectedSugarUnit;

  @override
  void dispose() {
    _ageController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _isfController.dispose();
    _carbRatioController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: EdgeInsets.symmetric(
        horizontal: SizeConfig.width * 0.06,
        vertical: SizeConfig.height * 0.05, // Increased from 0.03
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFormCard(),
          
          SizedBox(height: SizeConfig.height * 0.05),
          
          _buildSubmitButton(),
        ],
      ),
    );
  }



  Widget _buildFormCard() {
    return Container(
      padding: EdgeInsets.all(SizeConfig.width * 0.05),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
        border: Border.all(color: AppColors.secondary.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ProfileImagePicker(),
          SizedBox(height: SizeConfig.height * 0.04),
          _buildSectionTitle("Basic Metrics", Icons.person_outline),
          SizedBox(height: SizeConfig.height * 0.02),
          
          Row(
            children: [
              Expanded(
                child: CustomTextFormFieldWithTitle(
                  title: "Age",
                  labelText: "Years",
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: CustomTextFormFieldWithTitle(
                  title: "Weight",
                  labelText: "kg",
                  controller: _weightController,
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          
          SizedBox(height: SizeConfig.height * 0.02),
          CustomTextFormFieldWithTitle(
            title: "Height",
            labelText: "cm",
            controller: _heightController,
            keyboardType: TextInputType.number,
          ),

          SizedBox(height: SizeConfig.height * 0.04),
          _buildSectionTitle("Diabetes Profile", Icons.biotech_outlined),
          SizedBox(height: SizeConfig.height * 0.02),
          
          CustomDropDownButtonFormField<String>(
            items: AppConstants.diabetesTypes,
            title: "Diabetes Type",
            hintText: "Select Type",
            value: _selectedDiabetesType,
            onChanged: (val) => setState(() => _selectedDiabetesType = val),
            fillColor: AppColors.primary.withOpacity(0.03),
          ),
          
          SizedBox(height: SizeConfig.height * 0.02),
          
          CustomDropDownButtonFormField<String>(
            items: AppConstants.sugarTypes,
            title: "Preferred Sugar Unit",
            hintText: "Select Unit",
            value: _selectedSugarUnit,
            onChanged: (val) => setState(() => _selectedSugarUnit = val),
            fillColor: AppColors.primary.withOpacity(0.03),
          ),

          SizedBox(height: SizeConfig.height * 0.04),
          _buildSectionTitle("Insulin Settings", Icons.edit_note_outlined),
          SizedBox(height: SizeConfig.height * 0.02),
          
          Row(
            children: [
              Expanded(
                child: CustomTextFormFieldWithTitle(
                  title: "ISF",
                  labelText: "Value",
                  controller: _isfController,
                  keyboardType: TextInputType.number,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: CustomTextFormFieldWithTitle(
                  title: "Carb Ratio",
                  labelText: "Ratio",
                  controller: _carbRatioController,
                  keyboardType: TextInputType.number,
                ),
              ),
            ],
          ),
          SizedBox(height: SizeConfig.height * 0.04),
          _buildSectionTitle("Home Location", Icons.location_on_outlined),
          SizedBox(height: SizeConfig.height * 0.02),
          _buildLocationSection(context),
        ],
      ),
    ).animate().fadeIn(duration: 1.seconds, delay: 400.ms).slideY(begin: 0.1);
  }

  Widget _buildLocationSection(BuildContext context) {
    final cubit = context.read<CompleteProfileCubit>();
    return BlocBuilder<CompleteProfileCubit, CompleteProfileState>(
      builder: (context, state) {
        return LocationPicker(
          initialLocation: cubit.latitude != null 
              ? LatLng(cubit.latitude!, cubit.longitude!) 
              : null,
          isLoading: state is CompleteProfileLoading,
          helpText: "Tap on map to select your home location",
          onCaptureCurrent: () => cubit.captureLocation(),
          onLocationSelected: (latLng) {
            cubit.updateLocation(latLng.latitude, latLng.longitude);
          },
        );
      },
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(icon, color: AppColors.secondary, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: AppTextStyles.title16BlackBold.copyWith(
            letterSpacing: 0.5,
            color: AppColors.secondary,
          ),
        ),
      ],
    );
  }

  Widget _buildSubmitButton() {
    return Center(
      child: Container(
        width: SizeConfig.width * 0.8,
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: AppColors.secondary.withOpacity(0.2),
              blurRadius: 20,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: CustomElevatedButton(
          name: "Save Health Profile",
          backgroundColor: AppColors.secondary,
          onPressed: () {
            context.read<CompleteProfileCubit>().savePatientProfile(
                  age: _ageController.text,
                  height: _heightController.text,
                  weight: _weightController.text,
                  sugarType: _selectedSugarUnit,
                  diabetesType: _selectedDiabetesType,
                  isf: _isfController.text,
                  carbRatio: _carbRatioController.text,
                );
          },
        ),
      ),
    ).animate().fadeIn(duration: 800.ms, delay: 600.ms).scale(begin: const Offset(0.9, 0.9));
  }

}
