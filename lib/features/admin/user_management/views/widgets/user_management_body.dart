import 'package:animate_do/animate_do.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/extensions/app_extensions.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/admin/user_management/view_models/user_management_cubit/user_management_cubit.dart';
import 'package:khatwabekatwa/features/admin/user_management/view_models/user_management_cubit/user_management_state.dart';
import 'package:khatwabekatwa/features/admin/user_management/views/widgets/patient_card.dart';

class UserManagementBody extends StatelessWidget {
  const UserManagementBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserManagementCubit, UserManagementState>(
      buildWhen: (previous, current) => current is UserManagementLoading || current is UserManagementLoaded,
      listener: (context, state) {
        if (state is UserManagementActionLoading) {
          CustomQuickAlert.loading();
        } else if (state is UserManagementSuccess) {
          CustomQuickAlert.dismiss();
          CustomQuickAlert.success(message: state.message);
        } else if (state is UserManagementError) {
          CustomQuickAlert.dismiss();
          CustomQuickAlert.error(message: state.message);
        }
      },
      builder: (context, state) {
        if (state is UserManagementLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.primary),
          );
        }

        if (state is UserManagementLoaded) {
          return SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                _buildStatsBanner(state),
                SizedBox(height: 4.r),
                Expanded(child: _buildList(state)),
              ],
            ),
          );
        }

        return const SizedBox();
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.r, 20.r, 20.r, 12.r),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FadeInLeft(
            child: Text('Patients', style: AppTextStyles.title28PrimaryBold.copyWith(color: Colors.black87)),
          ),
          SizedBox(height: 3.r),
          FadeInLeft(
            delay: const Duration(milliseconds: 100),
            child: Text(
              'Manage all registered patients',
              style: AppTextStyles.title14Grey700,
            ),
          ),
          SizedBox(height: 14.r),
          FadeInDown(
            delay: const Duration(milliseconds: 150),
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: Colors.grey[100],
                borderRadius: BorderRadius.circular(14),
              ),
              child: TextField(
                onChanged: (val) =>
                    context.read<UserManagementCubit>().searchPatients(val),
                decoration: InputDecoration(
                  hintText: 'Search by name or email...',
                  hintStyle: AppTextStyles.title14Grey700,
                  prefixIcon: const Icon(Icons.search_rounded, color: Colors.grey, size: 20),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 14.r),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatsBanner(UserManagementLoaded state) {
    return FadeIn(
      delay: const Duration(milliseconds: 200),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 20.r),
        padding: EdgeInsets.symmetric(horizontal: 16.r, vertical: 12.r),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [AppColors.primary.withOpacity(0.9), AppColors.primary],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            const Icon(Icons.people_alt_rounded, color: Colors.white, size: 22),
            SizedBox(width: 10.r),
            Text(
              'Total: ',
              style: AppTextStyles.title14White70,
            ),
            Text(
              '${state.patients.length} Patients',
              style: AppTextStyles.title16WhiteBold,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildList(UserManagementLoaded state) {
    if (state.filteredPatients.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.search_off_rounded, size: 60.r, color: Colors.grey[300]),
            SizedBox(height: 12.r),
            Text('No patients found', style: AppTextStyles.title16Grey),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: EdgeInsets.fromLTRB(20.r, 16.r, 20.r, 30.r),
      itemCount: state.filteredPatients.length,
      itemBuilder: (context, index) {
        return FadeInUp(
          delay: Duration(milliseconds: index * 60),
          child: PatientCard(patient: state.filteredPatients[index]),
        );
      },
    );
  }
}
