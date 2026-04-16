import 'package:flutter/material.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class DoseCard extends StatelessWidget {
  final String title;
  final String value;
  final String unit;
  final IconData icon;
  final Color iconColor;
  final Color backgroundColor;

  const DoseCard({
    super.key,
    required this.title,
    required this.value,
    this.unit = '',
    required this.icon,
    this.iconColor = AppColors.primary,
    this.backgroundColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    bool isDefaultBg = backgroundColor == Colors.transparent;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(SizeConfig.width * 0.04),
      decoration: BoxDecoration(
        color: isDefaultBg ? Colors.white : backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.divider.withOpacity(0.5)),
        boxShadow: [
          BoxShadow(
            color: iconColor.withOpacity(0.08),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.all(SizeConfig.width * 0.035),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  iconColor.withOpacity(0.2),
                  iconColor.withOpacity(0.05),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              icon,
              color: iconColor,
              size: SizeConfig.width * 0.075,
            ),
          ),
          SizedBox(width: SizeConfig.width * 0.04),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.title16GreyW500,
                ),
                SizedBox(height: SizeConfig.height * 0.005),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      value,
                      style: AppTextStyles.title24BlackBold,
                    ),
                    if (unit.isNotEmpty) ...[
                      SizedBox(width: SizeConfig.width * 0.01),
                      Padding(
                        padding: EdgeInsets.only(bottom: SizeConfig.height * 0.005),
                        child: Text(
                          unit,
                          style: AppTextStyles.title14Grey,
                        ),
                      ),
                    ]
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
