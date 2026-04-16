import 'dart:io';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/extensions/app_extensions.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/helpers/pick_image.dart';
import 'package:khatwabekatwa/features/admin/articles_management/view_models/articles_management_cubit/articles_management_cubit.dart';
import 'package:khatwabekatwa/features/admin/articles_management/view_models/articles_management_cubit/articles_management_state.dart';

class AddArticleScreen extends StatefulWidget {
  final ArticlesManagementCubit parentCubit;

  const AddArticleScreen({super.key, required this.parentCubit});

  @override
  State<AddArticleScreen> createState() => _AddArticleScreenState();
}

class _AddArticleScreenState extends State<AddArticleScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _contentController = TextEditingController();
  final _categoryController = TextEditingController();
  final _authorController = TextEditingController();
  final _readTimeController = TextEditingController();

  File? _pickedImage;

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    _categoryController.dispose();
    _authorController.dispose();
    _readTimeController.dispose();
    super.dispose();
  }

  Future<void> _handleImagePick() async {
    final image = await pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _pickedImage = image;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // نستخدم الـ parentCubit مباشرة لضمان مزامنة البيانات والـ UI
    return BlocProvider.value(
      value: widget.parentCubit,
      child: BlocConsumer<ArticlesManagementCubit, ArticlesManagementState>(
        listener: (context, state) {
          if (state is ArticlesManagementSuccess) {
            if (state.message.contains('added')) {
              Navigator.pop(context);
              Future.delayed(const Duration(milliseconds: 300), () {
                CustomQuickAlert.success(message: state.message);
              });
            }
          } else if (state is ArticlesManagementError) {
            CustomQuickAlert.dismiss();
            CustomQuickAlert.error(message: state.message);
          }
        },
        builder: (context, state) {
          final isLoading = state is ArticlesManagementActionLoading;

          return Scaffold(
            backgroundColor: const Color(0xFFF8F9FB),
            body: SafeArea(
              child: Stack(
                children: [
                  Column(
                    children: [
                      _buildHeader(context),
                      Expanded(
                        child: SingleChildScrollView(
                          padding: EdgeInsets.all(20.r),
                          child: Form(
                            key: _formKey,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                _buildImagePicker(),
                                SizedBox(height: 24.r),
                                _buildField(
                                  controller: _titleController,
                                  label: 'Article Title',
                                  hint: 'Write a catchy title...',
                                  icon: Icons.title_rounded,
                                  validator: (v) => (v == null || v.isEmpty)
                                      ? 'Title is required'
                                      : null,
                                ),
                                SizedBox(height: 16.r),
                                _buildField(
                                  controller: _categoryController,
                                  label: 'Category',
                                  hint:
                                      'e.g. Nutrition, Exercise, Mental Health',
                                  icon: Icons.label_rounded,
                                  validator: (v) => (v == null || v.isEmpty)
                                      ? 'Category is required'
                                      : null,
                                ),
                                SizedBox(height: 16.r),
                                _buildField(
                                  controller: _authorController,
                                  label: 'Author',
                                  hint: 'Doctor or Admin name',
                                  icon: Icons.person_rounded,
                                  validator: (v) => (v == null || v.isEmpty)
                                      ? 'Author is required'
                                      : null,
                                ),
                                SizedBox(height: 16.r),
                                _buildField(
                                  controller: _readTimeController,
                                  label: 'Read Time',
                                  hint: 'e.g. 5 min',
                                  icon: Icons.access_time_rounded,
                                  validator: (v) => (v == null || v.isEmpty)
                                      ? 'Read time is required'
                                      : null,
                                ),
                                SizedBox(height: 16.r),
                                _buildField(
                                  controller: _contentController,
                                  label: 'Content',
                                  hint: 'Write the full article content...',
                                  icon: Icons.article_rounded,
                                  maxLines: 6,
                                  validator: (v) => (v == null || v.isEmpty)
                                      ? 'Content is required'
                                      : null,
                                ),
                                SizedBox(height: 30.r),
                                _buildPublishButton(context),
                                SizedBox(height: 20.r),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  // الـ Loading المطور كـ Overlay لضمان عدم حدوث مشاكل في التنقل
                  if (isLoading)
                    Container(
                      color: Colors.black.withOpacity(0.5),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primary,
                          strokeWidth: 5,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildImagePicker() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Article Image', style: AppTextStyles.title14BlackColorW600),
        SizedBox(height: 10.r),
        GestureDetector(
          onTap: _handleImagePick,
          child: Container(
            height: 180.r,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[200]!),
              image: _pickedImage != null
                  ? DecorationImage(
                      image: FileImage(_pickedImage!),
                      fit: BoxFit.cover,
                    )
                  : null,
            ),
            child: _pickedImage == null
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.add_photo_alternate_rounded,
                        color: AppColors.primary.withOpacity(0.5),
                        size: 48,
                      ),
                      SizedBox(height: 8.r),
                      Text(
                        'Tap to select article cover',
                        style: AppTextStyles.title14Grey700,
                      ),
                    ],
                  )
                : Stack(
                    children: [
                      Positioned(
                        right: 10,
                        top: 10,
                        child: CircleAvatar(
                          backgroundColor: Colors.black54,
                          child: IconButton(
                            icon: const Icon(Icons.close, color: Colors.white),
                            onPressed: () =>
                                setState(() => _pickedImage = null),
                          ),
                        ),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 12.r),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 1)),
        ],
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 20),
            style: IconButton.styleFrom(
              backgroundColor: Colors.grey[100],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(width: 12.r),
          Text('New Article', style: AppTextStyles.title18BlackBold),
        ],
      ),
    );
  }

  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    String? Function(String?)? validator,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTextStyles.title14BlackColorW600),
        SizedBox(height: 6.r),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextStyles.title14Grey700,
            prefixIcon: maxLines == 1
                ? Icon(icon, color: AppColors.primary, size: 20)
                : null,
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.r,
              vertical: maxLines > 1 ? 14.r : 0,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: Colors.grey[200]!),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(color: AppColors.primary, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Colors.red),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPublishButton(BuildContext context) {
    return SizedBox(
      height: 52,
      child: ElevatedButton.icon(
        onPressed: () => _publish(context),
        icon: const Icon(Icons.publish_rounded, color: Colors.white),
        label: Text('Publish Article', style: AppTextStyles.title16WhiteBold),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          elevation: 3,
          shadowColor: AppColors.primary.withOpacity(0.4),
        ),
      ),
    );
  }

  void _publish(BuildContext context) {
    if (_formKey.currentState!.validate()) {
      if (_pickedImage == null) {
        CustomQuickAlert.error(message: 'Please select an article image');
        return;
      }

      context.read<ArticlesManagementCubit>().addArticle(
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
        category: _categoryController.text.trim(),
        author: _authorController.text.trim(),
        imageFile: _pickedImage,
        readTime: _readTimeController.text.trim(),
      );
    }
  }
}
