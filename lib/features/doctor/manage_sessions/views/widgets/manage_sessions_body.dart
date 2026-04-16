import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/models/doctor_session_model.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/view_models/manage_sessions_cubit/manage_sessions_cubit.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/view_models/manage_sessions_cubit/manage_sessions_state.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/views/widgets/session_type_card.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/views/widgets/add_session_bottom_sheet.dart';
import 'package:khatwabekatwa/core/widgets/loading_widget.dart';

import 'dart:math' as math;
import 'dart:ui';

class ManageSessionsBody extends StatefulWidget {
  const ManageSessionsBody({super.key});

  @override
  State<ManageSessionsBody> createState() => _ManageSessionsBodyState();
}

class _ManageSessionsBodyState extends State<ManageSessionsBody> with SingleTickerProviderStateMixin {
  late AnimationController _bgAnimationController;

  @override
  void initState() {
    super.initState();
    _bgAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _bgAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildAnimatedBackground(),
        BlocBuilder<ManageSessionsCubit, ManageSessionsState>(
          builder: (context, state) {
            if (state is ManageSessionsLoading) {
              return const Center(child: LoadingWidget());
            } else if (state is ManageSessionsLoaded) {
              return Column(
                children: [
                  _buildHeader(),
                  SizedBox(height: SizeConfig.height * 0.01),
                  _buildTabSwitcher(context, state.selectedTabIndex),
                  SizedBox(height: SizeConfig.height * 0.02),
                  Expanded(
                    child: _buildSessionList(state),
                  ),
                  _buildAddButton(context, state.selectedTabIndex == 0 ? SessionType.online : SessionType.offline),
                ],
              );
            } else if (state is ManageSessionsError) {
              return Center(child: Text(state.message));
            }
            return const SizedBox.shrink();
          },
        ),
      ],
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _bgAnimationController,
      builder: (context, child) {
        return Stack(
          children: [
            Positioned(
              top: -100 + (math.sin(_bgAnimationController.value * 2 * math.pi) * 60),
              left: -100 + (math.cos(_bgAnimationController.value * 2 * math.pi) * 60),
              child: _buildBlurCircle(AppColors.primary.withOpacity(0.08), 300),
            ),
            Positioned(
              bottom: 150 + (math.cos(_bgAnimationController.value * 2 * math.pi) * 50),
              right: -60 + (math.sin(_bgAnimationController.value * 2 * math.pi) * 50),
              child: _buildBlurCircle(const Color(0xFFC084FC).withOpacity(0.06), 280),
            ),
          ],
        );
      },
    );
  }

  Widget _buildBlurCircle(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(color: Colors.transparent),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05, vertical: SizeConfig.height * 0.02),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Configure Your Availability', style: AppTextStyles.title24BlackBold),
          SizedBox(height: 8),
          Text('Manage your online and clinic sessions separately.', style: AppTextStyles.title14Grey),
        ],
      ),
    );
  }

  Widget _buildTabSwitcher(BuildContext context, int selectedIndex) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
      height: 55,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.divider.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          _buildTabItem(context, 'Online', 0, selectedIndex),
          _buildTabItem(context, 'Offline', 1, selectedIndex),
        ],
      ),
    );
  }

  Widget _buildTabItem(BuildContext context, String title, int index, int selectedIndex) {
    final isSelected = index == selectedIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () => context.read<ManageSessionsCubit>().changeTab(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: isSelected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
            boxShadow: isSelected? [BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2))] : [],
          ),
          alignment: Alignment.center,
          child: Text(
            title,
            style: isSelected 
              ? AppTextStyles.title16BlackBold.copyWith(color: AppColors.primary)
              : AppTextStyles.title16Grey.copyWith(fontWeight: FontWeight.w500),
          ),
        ),
      ),
    );
  }

  Widget _buildSessionList(ManageSessionsLoaded state) {
    final sessions = state.selectedTabIndex == 0 ? state.onlineSessions : state.offlineSessions;

    if (sessions.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.event_note_outlined, size: 64, color: AppColors.textLight.withOpacity(0.5)),
            SizedBox(height: 16),
            Text('No sessions configured yet', style: AppTextStyles.title16Grey),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
      itemCount: sessions.length,
      itemBuilder: (context, index) {
        return SessionTypeCard(session: sessions[index], index: index);
      },
    );
  }

  Widget _buildAddButton(BuildContext context, SessionType type) {
    return Padding(
      padding: EdgeInsets.all(SizeConfig.width * 0.05),
      child: ElevatedButton.icon(
        onPressed: () => _showAddBottomSheet(context, type),
        icon: const Icon(Icons.add_rounded),
        label: const Text('Add New Slot'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          minimumSize: Size(double.infinity, 55),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          textStyle: AppTextStyles.title18WhiteW600,
        ),
      ),
    );
  }

  void _showAddBottomSheet(BuildContext context, SessionType type) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: context.read<ManageSessionsCubit>(),
        child: AddSessionBottomSheet(initialType: type),
      ),
    );
  }
}
