import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/profile/models/user_profile_model.dart';
import 'package:khatwabekatwa/features/profile/view_models/profile_cubit/profile_cubit.dart';
import 'package:khatwabekatwa/features/profile/view_models/profile_cubit/profile_state.dart';

class EditProfileScreen extends StatefulWidget {
  final UserProfileModel user;
  const EditProfileScreen({super.key, required this.user});

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _heightController;
  late final TextEditingController _weightController;
  late final TextEditingController _isfController;
  late final TextEditingController _carbRatioController;
  late final TextEditingController _targetSugarController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.name);
    _heightController = TextEditingController(
      text: widget.user.height > 0 ? widget.user.height.toString() : '',
    );
    _weightController = TextEditingController(
      text: widget.user.weight > 0 ? widget.user.weight.toString() : '',
    );
    _isfController = TextEditingController(
      text: widget.user.isf > 0 ? widget.user.isf.toString() : '',
    );
    _carbRatioController = TextEditingController(
      text: widget.user.carbRatio > 0 ? widget.user.carbRatio.toString() : '',
    );
    _targetSugarController = TextEditingController(
      text: widget.user.targetSugar > 0
          ? widget.user.targetSugar.toString()
          : '',
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _isfController.dispose();
    _carbRatioController.dispose();
    _targetSugarController.dispose();
    super.dispose();
  }

  void _save(BuildContext ctx) {
    if (!_formKey.currentState!.validate()) return;

    ctx.read<ProfileCubit>().saveProfile(
      name: _nameController.text.trim(),
      height: double.tryParse(_heightController.text) ?? widget.user.height,
      weight: double.tryParse(_weightController.text) ?? widget.user.weight,
      isf: double.tryParse(_isfController.text) ?? widget.user.isf,
      carbRatio:
          double.tryParse(_carbRatioController.text) ?? widget.user.carbRatio,
      targetSugar:
          double.tryParse(_targetSugarController.text) ??
          widget.user.targetSugar,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ProfileCubit()..fetchProfile(),
      child: BlocListener<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileUpdateSuccess) {
            CustomQuickAlert.success(
              title: 'Saved!',
              message: 'Your profile has been updated successfully.',
            );
            Future.delayed(const Duration(seconds: 2), () {
              if (context.mounted) Navigator.pop(context);
            });
          } else if (state is ProfileError) {
            CustomQuickAlert.error(
              title: 'Error',
              message: state.message,
            );
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          body: BlocBuilder<ProfileCubit, ProfileState>(
            builder: (context, state) {
              final isLoading = state is ProfileLoading;
            return Stack(
              children: [
                // Top gradient header
                Container(
                  height: SizeConfig.height * 0.28,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.textPrimary, AppColors.primaryDark],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.vertical(
                      bottom: Radius.circular(40),
                    ),
                  ),
                ),

                SafeArea(
                  child: Column(
                    children: [
                      // Top bar
                      Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: SizeConfig.width * 0.04,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                color: Colors.white,
                                size: 20,
                              ),
                              onPressed: () => Navigator.pop(context),
                            ),
                            const Spacer(),
                            Text(
                              'Edit Profile',
                              style: AppTextStyles.title18WhiteBold,
                            ),
                            const Spacer(),
                            const SizedBox(width: 48),
                          ],
                        ),
                      ).animate().fade().slideY(begin: -0.2),

                      // Avatar placeholder
                      Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.white30,
                                width: 2,
                              ),
                              color: Colors.white10,
                            ),
                            child:
                                widget.user.image.isNotEmpty &&
                                    widget.user.image.startsWith('http')
                                ? CircleAvatar(
                                    radius: 44,
                                    backgroundImage: NetworkImage(
                                      widget.user.image,
                                    ),
                                  )
                                : CircleAvatar(
                                    radius: 44,
                                    backgroundColor: AppColors.primary,
                                    child: Text(
                                      widget.user.name.isNotEmpty
                                          ? widget.user.name[0].toUpperCase()
                                          : 'U',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 32,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                          )
                          .animate()
                          .fade(delay: 100.ms)
                          .scale(curve: Curves.easeOutBack),

                      SizedBox(height: SizeConfig.height * 0.03),

                      // Form card
                      Expanded(
                        child: Container(
                          margin: EdgeInsets.symmetric(
                            horizontal: SizeConfig.width * 0.05,
                          ),
                          padding: const EdgeInsets.all(24),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(30),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 30,
                                offset: const Offset(0, 10),
                              ),
                            ],
                          ),
                          child: Form(
                            key: _formKey,
                            child: SingleChildScrollView(
                              physics: const BouncingScrollPhysics(),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  _sectionTitle(
                                    'Personal Info',
                                    Icons.person_outline_rounded,
                                  ),
                                  const SizedBox(height: 16),
                                  _buildField(
                                    'Full Name',
                                    _nameController,
                                    Icons.badge_outlined,
                                    required: true,
                                  ),
                                  _buildField(
                                    'Height (cm)',
                                    _heightController,
                                    Icons.height_rounded,
                                    isNumber: true,
                                  ),
                                  _buildField(
                                    'Weight (kg)',
                                    _weightController,
                                    Icons.monitor_weight_outlined,
                                    isNumber: true,
                                  ),

                                  SizedBox(height: SizeConfig.height * 0.025),
                                  _sectionTitle(
                                    'Medical Parameters',
                                    Icons.medical_services_outlined,
                                  ),
                                  const SizedBox(height: 8),
                                  _medParamNote(),
                                  const SizedBox(height: 12),
                                  _buildField(
                                    'Target Blood Sugar (mg/dL)',
                                    _targetSugarController,
                                    Icons.track_changes_rounded,
                                    isNumber: true,
                                  ),
                                  _buildField(
                                    'ISF – Insulin Sensitivity Factor',
                                    _isfController,
                                    Icons.science_outlined,
                                    isNumber: true,
                                  ),
                                  _buildField(
                                    'ICR – Carb Ratio (g/unit)',
                                    _carbRatioController,
                                    Icons.local_dining_outlined,
                                    isNumber: true,
                                  ),

                                  SizedBox(height: SizeConfig.height * 0.03),

                                  // Save Button
                                  SizedBox(
                                        width: double.infinity,
                                        child: ElevatedButton(
                                          onPressed: isLoading
                                              ? null
                                              : () => _save(context),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor: AppColors.primary,
                                            padding: const EdgeInsets.symmetric(
                                              vertical: 18,
                                            ),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(20),
                                            ),
                                            elevation: 0,
                                          ),
                                          child: isLoading
                                              ? const SizedBox(
                                                  width: 22,
                                                  height: 22,
                                                  child:
                                                      CircularProgressIndicator(
                                                        color: Colors.white,
                                                        strokeWidth: 2,
                                                      ),
                                                )
                                              : Text(
                                                  'Save Changes',
                                                  style: AppTextStyles
                                                      .title16WhiteW600,
                                                ),
                                        ),
                                      )
                                      .animate()
                                      .fade(delay: 400.ms)
                                      .slideY(begin: 0.2),
                                ],
                              ),
                            ),
                          ),
                        ).animate().fade(delay: 200.ms).slideY(begin: 0.1),
                      ),

                      SizedBox(height: SizeConfig.height * 0.02),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    ),   // closes BlocListener
    );   // closes BlocProvider
  }

  Widget _sectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: AppColors.primary, size: 18),
        ),
        const SizedBox(width: 12),
        Text(title, style: AppTextStyles.title16Black87),
      ],
    );
  }

  Widget _medParamNote() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.amber.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded, color: Colors.amber, size: 18),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              'These values are set by your doctor. Only update if advised.',
              style: AppTextStyles.title12Grey.copyWith(
                color: Colors.amber[800],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildField(
    String label,
    TextEditingController controller,
    IconData icon, {
    bool isNumber = false,
    bool required = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber
            ? const TextInputType.numberWithOptions(decimal: true)
            : TextInputType.text,
        validator: required
            ? (v) => (v == null || v.trim().isEmpty) ? 'Required field' : null
            : null,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: AppTextStyles.title12Grey,
          prefixIcon: Icon(icon, color: AppColors.primary, size: 20),
          filled: true,
          fillColor: AppColors.background,
          contentPadding: const EdgeInsets.symmetric(
            vertical: 16,
            horizontal: 16,
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
          ),
        ),
      ),
    );
  }
}
