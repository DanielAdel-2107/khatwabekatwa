import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class CustomDropDownButtonFormField<T> extends StatelessWidget {
  const CustomDropDownButtonFormField({
    super.key,
    required this.items,
    this.controller,
    this.hintText,
    this.title,
    this.onChanged,
    this.fillColor,
    this.itemLabelBuilder,
    this.value,
  });

  final List<T> items;
  final T? value; // ✅ دي هي القيمة المختارة حاليًا

  final TextEditingController? controller;
  final String? hintText;
  final String? title;
  final Function(T?)? onChanged;
  final Color? fillColor;

  final String Function(T)? itemLabelBuilder;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (title != null) ...[
          Text(
            title!,
            style: AppTextStyles.title14BlackW600.copyWith(
              color: AppColors.textPrimary.withOpacity(0.8),
            ),
          ),
          SizedBox(height: SizeConfig.height * 0.01),
        ],
        DropdownButtonFormField<T>(
          initialValue: value,
          selectedItemBuilder: (BuildContext context) {
            return items.map<Widget>((T item) {
              return Text(
                itemLabelBuilder != null
                    ? itemLabelBuilder!(item)
                    : item.toString(),
                style: AppTextStyles.title16BlackW500.copyWith(color: AppColors.textPrimary),
              );
            }).toList();
          },
          items: items
              .map(
                (e) => DropdownMenuItem<T>(
                  value: e,
                  child: Text(
                    itemLabelBuilder != null
                        ? itemLabelBuilder!(e)
                        : e.toString(),
                    style: AppTextStyles.title16WhiteW500,
                  ),
                ),
              )
              .toList(),
          onChanged: (val) {
            if (controller != null) {
              controller!.text = val.toString();
            }
            if (onChanged != null) onChanged!(val);
          },
          isExpanded: true,
          icon: const Icon(Icons.keyboard_arrow_down_rounded, color: AppColors.primary),
          iconEnabledColor: AppColors.primary,
          iconDisabledColor: Colors.grey,
          dropdownColor: AppColors.primary,
          style: AppTextStyles.title16BlackW500.copyWith(color: AppColors.textPrimary),
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(
              horizontal: SizeConfig.width * 0.04,
              vertical: SizeConfig.height * 0.018,
            ),
            filled: true,
            fillColor: fillColor ?? AppColors.inputFill,
            border: buildBorder(Colors.transparent),
            enabledBorder: buildBorder(AppColors.divider.withOpacity(0.5)),
            focusedBorder: buildBorder(AppColors.primary),
            hintText: hintText ?? "Select",
            hintStyle: AppTextStyles.title14Grey,
          ),
        ),
      ],
    );
  }

  OutlineInputBorder buildBorder(Color color) {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: color, width: 1.2),
    );
  }
}
