import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/constants/app_constants.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/widgets/custom_drop_down_button_form_field.dart';
import 'package:khatwabekatwa/core/widgets/custom_elevated_button.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:khatwabekatwa/core/widgets/custom_text_form_field_with_title.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/view_models/cubit/complete_profile_cubit.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/view_models/cubit/complete_profile_state.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/views/widgets/doctor_location_picker.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/views/widgets/profile_image_picker.dart';

class CompleteDoctorProfileBody extends StatefulWidget {
  const CompleteDoctorProfileBody({super.key});

  @override
  State<CompleteDoctorProfileBody> createState() =>
      _CompleteDoctorProfileBodyState();
}

class _CompleteDoctorProfileBodyState extends State<CompleteDoctorProfileBody> {
  final _addressController = TextEditingController();
  final _priceController = TextEditingController();
  String? _selectedSpecialty;

  @override
  void dispose() {
    _addressController.dispose();
    _priceController.dispose();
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
        border: Border.all(color: AppColors.primary.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const ProfileImagePicker(),
          SizedBox(height: SizeConfig.height * 0.04),
          _buildSectionTitle("Specialization", Icons.medical_services_outlined),
          SizedBox(height: SizeConfig.height * 0.015),
          CustomDropDownButtonFormField<String>(
            items: AppConstants.medicalSpecialties,
            hintText: "Select your specialty",
            value: _selectedSpecialty,
            onChanged: (val) {
              setState(() {
                _selectedSpecialty = val;
              });
            },
            fillColor: AppColors.primary.withOpacity(0.03),
          ),

          SizedBox(height: SizeConfig.height * 0.04),
          _buildSectionTitle("Clinic Information", Icons.location_on_outlined),
          SizedBox(height: SizeConfig.height * 0.02),
          CustomTextFormFieldWithTitle(
            title: "Clinic Address",
            labelText: "Enter address",
            controller: _addressController,
            fillColor: AppColors.primary.withOpacity(0.03),
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          CustomTextFormFieldWithTitle(
            title: "Consultation Fee",
            labelText: "EGP",
            controller: _priceController,
            keyboardType: TextInputType.number,
            fillColor: AppColors.primary.withOpacity(0.03),
          ),

          SizedBox(height: SizeConfig.height * 0.04),
          _buildSectionTitle("Location Information", Icons.map_outlined),
          SizedBox(height: SizeConfig.height * 0.02),
          _buildLocationSection(context),

          SizedBox(height: SizeConfig.height * 0.04),
          _buildSectionTitle("Authentication", Icons.verified_user_outlined),
          SizedBox(height: SizeConfig.height * 0.015),
          BlocBuilder<CompleteProfileCubit, CompleteProfileState>(
            buildWhen: (previous, current) => current is LicenseImagePicked,
            builder: (context, state) {
              return _buildUploadSection(context);
            },
          ),
        ],
      ),
    ).animate().fadeIn(duration: 1.seconds, delay: 400.ms).slideY(begin: 0.1);
  }

  Widget _buildLocationSection(BuildContext context) {
    final cubit = context.read<CompleteProfileCubit>();
    return BlocBuilder<CompleteProfileCubit, CompleteProfileState>(
      builder: (context, state) {
        return DoctorLocationPicker(
          initialLocation: cubit.latitude != null 
              ? LatLng(cubit.latitude!, cubit.longitude!) 
              : null,
          isLoading: state is CompleteProfileLoading,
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
        Icon(icon, color: AppColors.primary, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: AppTextStyles.title16BlackBold.copyWith(letterSpacing: 0.5),
        ),
      ],
    );
  }

  Widget _buildUploadSection(BuildContext context) {
    final cubit = context.read<CompleteProfileCubit>();
    final File? image = cubit.licenseImage;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      decoration: BoxDecoration(
        color: AppColors.primary.withOpacity(0.02),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primary.withOpacity(0.2),
          style: BorderStyle.solid,
          width: 1,
        ),
      ),
      child: Column(
        children: [
          if (image != null)
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    image,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: GestureDetector(
                    onTap: () => cubit.pickLicenseImage(),
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.edit_rounded,
                        color: AppColors.primary,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            )
          else
            Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.cloud_upload_outlined,
                    color: AppColors.primary,
                    size: 30,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  "Upload Medical License",
                  style: AppTextStyles.title14BlackW600,
                ),
                const SizedBox(height: 4),
                Text(
                  "PDF, JPG or PNG (Max 5MB)",
                  style: AppTextStyles.title12Grey,
                ),
              ],
            ),
          const SizedBox(height: 16),
          if (image == null)
            TextButton.icon(
              onPressed: () => cubit.pickLicenseImage(),
              icon: const Icon(Icons.add_rounded),
              label: const Text("Select Document"),
              style: TextButton.styleFrom(
                foregroundColor: AppColors.primary,
                backgroundColor: AppColors.primary.withOpacity(0.05),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSubmitButton() {
    return Center(
          child: Container(
            width: SizeConfig.width * 0.8,
            decoration: BoxDecoration(
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.25),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: CustomElevatedButton(
              name: "Complete My Profile",
              onPressed: () {
                context.read<CompleteProfileCubit>().saveDoctorProfile(
                  specialty: _selectedSpecialty,
                  clinicAddress: _addressController.text,
                  price: _priceController.text,
                );
              },
            ),
          ),
        )
        .animate()
        .fadeIn(duration: 800.ms, delay: 600.ms)
        .scale(begin: const Offset(0.9, 0.9));
  }
}
