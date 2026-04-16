import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/widgets/custom_elevated_button.dart';
import 'package:khatwabekatwa/core/widgets/custom_text_form_field.dart';

class RatingDialogBody extends StatefulWidget {
  final Function(int rating, String comment) onSubmit;
  final bool isLoading;

  const RatingDialogBody({
    super.key,
    required this.onSubmit,
    this.isLoading = false,
  });

  @override
  State<RatingDialogBody> createState() => _RatingDialogBodyState();
}

class _RatingDialogBodyState extends State<RatingDialogBody> {
  int _selectedRating = 0;
  final TextEditingController _commentController = TextEditingController();

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(SizeConfig.width * 0.05),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.02),
          Text(
            'Rate Your Experience',
            style: AppTextStyles.title18Black.copyWith(
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.01),
          Text(
            'Your feedback helps others choose the right doctor',
            textAlign: TextAlign.center,
            style: AppTextStyles.title14Black.copyWith(color: Colors.grey[600]),
          ),
          SizedBox(height: SizeConfig.height * 0.03),

          // Star Rating
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: List.generate(5, (index) {
              final starIndex = index + 1;
              final isSelected = starIndex <= _selectedRating;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedRating = starIndex;
                  });
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child:
                      Icon(
                            isSelected
                                ? Icons.star_rounded
                                : Icons.star_outline_rounded,
                            color: isSelected ? Colors.amber : Colors.grey[300],
                            size: SizeConfig.width * 0.12,
                          )
                          .animate(target: isSelected ? 1 : 0)
                          .scale(
                            begin: const Offset(1, 1),
                            end: const Offset(1.2, 1.2),
                            duration: 200.ms,
                          )
                          .then()
                          .scale(
                            begin: const Offset(1.2, 1.2),
                            end: const Offset(1, 1),
                            duration: 200.ms,
                          ),
                ),
              );
            }),
          ),

          SizedBox(height: SizeConfig.height * 0.03),

          CustomTextFormField(
            hintText: 'Add your comment (optional)',
            maxline: 3,
            controller: _commentController,
          ),

          SizedBox(height: SizeConfig.height * 0.04),

          if (widget.isLoading)
            const CircularProgressIndicator()
          else
            CustomElevatedButton(
              onPressed: _selectedRating == 0
                  ? null
                  : () => widget.onSubmit(
                      _selectedRating,
                      _commentController.text,
                    ),
              name: 'Submit Rating',
            ),
        ],
      ),
    );
  }
}
