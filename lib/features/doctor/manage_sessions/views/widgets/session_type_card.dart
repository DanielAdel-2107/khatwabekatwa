import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/models/doctor_session_model.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/view_models/manage_sessions_cubit/manage_sessions_cubit.dart';

class SessionTypeCard extends StatelessWidget {
  final DoctorSessionModel session;
  final int index;

  const SessionTypeCard({
    super.key,
    required this.session,
    required this.index,
  });

  @override
  Widget build(BuildContext context) {
    return FadeInUp(
      delay: Duration(milliseconds: 100 * index),
      child: Container(
        margin: EdgeInsets.only(bottom: SizeConfig.height * 0.02),
        padding: EdgeInsets.all(SizeConfig.width * 0.04),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (session.type == SessionType.online ? AppColors.primary : AppColors.secondary).withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(
                session.type == SessionType.online ? Icons.videocam_rounded : Icons.location_on_rounded,
                color: session.type == SessionType.online ? AppColors.primary : AppColors.secondary,
                size: 28,
              ),
            ),
            SizedBox(width: SizeConfig.width * 0.04),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    session.time,
                    style: AppTextStyles.title18BlackW600,
                  ),
                  SizedBox(height: 4),
                  Text(
                    '${session.price} EGP / Session',
                    style: AppTextStyles.title14Grey,
                  ),
                ],
              ),
            ),
            Switch.adaptive(
              value: session.isActive,
              activeColor: AppColors.primary,
              onChanged: (value) => context.read<ManageSessionsCubit>().toggleSessionStatus(session.id),
            ),
            IconButton(
              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.error),
              onPressed: () => context.read<ManageSessionsCubit>().deleteSession(session.id),
            ),
          ],
        ),
      ),
    );
  }
}
