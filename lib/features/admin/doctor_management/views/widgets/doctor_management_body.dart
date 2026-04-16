import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/extensions/app_extensions.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/features/admin/doctor_management/view_models/doctor_management_cubit/doctor_management_cubit.dart';
import 'package:khatwabekatwa/features/admin/doctor_management/view_models/doctor_management_cubit/doctor_management_state.dart';
import 'package:khatwabekatwa/features/admin/doctor_management/views/widgets/doctor_approval_card.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';

class DoctorManagementBody extends StatelessWidget {
  const DoctorManagementBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DoctorManagementCubit, DoctorManagementState>(
      buildWhen: (previous, current) => current is DoctorManagementLoading || current is DoctorManagementLoaded,
      listener: (context, state) {
        if (state is DoctorManagementActionLoading) {
          CustomQuickAlert.loading();
        } else if (state is DoctorManagementSuccess) {
          CustomQuickAlert.dismiss();
          CustomQuickAlert.success(message: state.message);
        } else if (state is DoctorManagementError) {
          CustomQuickAlert.dismiss();
          CustomQuickAlert.error(message: state.message);
        }
      },
      builder: (context, state) {
        if (state is DoctorManagementLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is DoctorManagementLoaded) {
          final List<dynamic> doctors;
          if (state.selectedTabIndex == 0) {
            doctors = state.pendingDoctors;
          } else if (state.selectedTabIndex == 1) {
            doctors = state.approvedDoctors;
          } else {
            doctors = state.rejectedDoctors;
          }

          return Column(
            children: [
              _buildTabs(context, state),
              Expanded(
                child: doctors.isEmpty
                    ? _buildEmptyState()
                    : ListView.builder(
                        padding: EdgeInsets.symmetric(
                          horizontal: 5.w,
                          vertical: 2.h,
                        ),
                        itemCount: doctors.length,
                        itemBuilder: (context, index) {
                          final doctor = doctors[index];
                          return DoctorApprovalCard(
                            doctor: doctor,
                            onApprove: () => 
                                context.read<DoctorManagementCubit>().updateDoctorStatus(doctor.id, 'approved'),
                            onReject: () => 
                                context.read<DoctorManagementCubit>().updateDoctorStatus(doctor.id, 'rejected'),
                          );
                        },
                      ),
              ),
            ],
          );
        }

        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildTabs(BuildContext context, DoctorManagementLoaded state) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          _buildTabItem(context, 'Pending', 0, state.selectedTabIndex == 0),
          _buildTabItem(context, 'Approved', 1, state.selectedTabIndex == 1),
          _buildTabItem(context, 'Rejected', 2, state.selectedTabIndex == 2),
        ],
      ),
    );
  }

  Widget _buildTabItem(BuildContext context, String title, int index, bool isSelected) {
    return Expanded(
      child: GestureDetector(
        onTap: () => context.read<DoctorManagementCubit>().changeTab(index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary.withOpacity(0.1) : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: AppTextStyles.title14BlackW600.copyWith(
              color: isSelected ? AppColors.primary : Colors.black54,
              fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.person_search_rounded, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(
            'No Doctors Found',
            style: AppTextStyles.title18BlackBold.copyWith(color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
