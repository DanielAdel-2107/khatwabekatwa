import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/profile/models/user_profile_model.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';

class HomeHeader extends StatelessWidget {
  final UserProfileModel? user;

  const HomeHeader({super.key, this.user});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Good Mood,',
              style: AppTextStyles.title16Grey.copyWith(
                letterSpacing: 1,
                fontSize: SizeConfig.width * 0.04,
              ),
            ),
            Text(
              user?.name ?? 'User',
              style: AppTextStyles.title28Black87Bold.copyWith(
                fontSize: SizeConfig.width * 0.07,
              ),
            ),
          ],
        ),
        // Premium Profile Avatar Placeholder or Notification Icon
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF1A56DB)],
            ),
          ),
          child: CircleAvatar(
            radius: SizeConfig.width * 0.065,
            backgroundColor: Colors.white,
            child: CircleAvatar(
              radius: SizeConfig.width * 0.058,
              backgroundImage: NetworkImage(
                user?.image ?? 'https://cdn.pixabay.com/photo/2015/10/05/22/37/blank-profile-picture-973460_1280.png',
              ),
            ),
          ),
        ).animate().scale(delay: 400.ms, curve: Curves.elasticOut),
      ],
    ).animate().fade().slideX(begin: -0.2);
  }
}
