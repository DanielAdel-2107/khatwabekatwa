import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/medical_tips/view_models/medical_tips_cubit/medical_tips_cubit.dart';
import 'package:khatwabekatwa/features/medical_tips/view_models/medical_tips_cubit/medical_tips_state.dart';
import 'package:khatwabekatwa/features/medical_tips/models/tip_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class MedicalTipsScreen extends StatelessWidget {
  const MedicalTipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MedicalTipsCubit(getIt<SupabaseClient>())..loadTips(),
      child: Scaffold(
        backgroundColor: AppColors.background,
        body: SafeArea(
          child: BlocBuilder<MedicalTipsCubit, MedicalTipsState>(
            builder: (context, state) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAppBar(context),
                  _buildCategories(context, state),
                  Expanded(
                    child: _buildContent(context, state),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(SizeConfig.width * 0.06, 20, SizeConfig.width * 0.06, 20),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Medical Tips', style: AppTextStyles.title28BlackW700),
              Text('Handpicked advice for you 🌿', style: AppTextStyles.title14Grey),
            ],
          ),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
            ),
            child: IconButton(
              icon: const Icon(Icons.bookmark_border_rounded, color: AppColors.primary),
              onPressed: () {},
            ),
          ),
        ],
      ).animate().fade().slideY(begin: -0.1, end: 0),
    );
  }

  Widget _buildCategories(BuildContext context, MedicalTipsState state) {
    final categories = ['All', 'Nutrition', 'Exercise', 'Insulin', 'Mental Health'];
    String selected = 'All';
    if (state is MedicalTipsLoaded) selected = state.selectedCategory;

    return Container(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.06),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          bool isSelected = categories[index] == selected;
          return GestureDetector(
            onTap: () => context.read<MedicalTipsCubit>().filterByCategory(categories[index]),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 20),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? AppColors.primary : Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: isSelected ? [BoxShadow(color: AppColors.primary.withOpacity(0.3), blurRadius: 8)] : [],
              ),
              child: Text(
                categories[index],
                style: isSelected ? AppTextStyles.title14WhiteW600 : AppTextStyles.title14Grey.copyWith(fontWeight: FontWeight.w600),
              ),
            ),
          );
        },
      ),
    ).animate().fade(delay: 100.ms).slideX(begin: 0.1, end: 0);
  }

  Widget _buildContent(BuildContext context, MedicalTipsState state) {
    if (state is MedicalTipsLoading) {
      return const Center(child: CircularProgressIndicator());
    } else if (state is MedicalTipsLoaded) {
      return ListView.builder(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(SizeConfig.width * 0.06, 20, SizeConfig.width * 0.06, 40),
        itemCount: state.tips.length,
        itemBuilder: (context, index) {
          return _buildTipCard(state.tips[index])
              .animate()
              .fade(delay: (index * 100).ms)
              .slideY(begin: 0.1, end: 0);
        },
      );
    } else if (state is MedicalTipsError) {
      return Center(child: Text(state.message));
    }
    return Container();
  }

  Widget _buildTipCard(TipModel tip) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 180,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
              image: DecorationImage(image: NetworkImage(tip.image), fit: BoxFit.cover),
            ),
            child: Align(
              alignment: Alignment.topRight,
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.4),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.access_time_filled_rounded, color: Colors.white, size: 14),
                    const SizedBox(width: 4),
                    Text(tip.readTime, style: AppTextStyles.title12WhiteW500),
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(tip.category, style: AppTextStyles.title12PrimaryColorW500),
                    ),
                    const Spacer(),
                    Text(tip.date, style: AppTextStyles.title12Grey),
                  ],
                ),
                const SizedBox(height: 12),
                Text(tip.title, style: AppTextStyles.title18BlackBold),
                const SizedBox(height: 8),
                Text(
                  tip.content,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.title14Grey.copyWith(height: 1.5),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    const CircleAvatar(
                      radius: 12,
                      backgroundColor: AppColors.primary,
                      child: Icon(Icons.person_outline_rounded, size: 14, color: Colors.white),
                    ),
                    const SizedBox(width: 8),
                    Text(tip.author, style: AppTextStyles.title12BlackColorW400),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: Row(
                        children: [
                          Text('Read More', style: AppTextStyles.title14PrimaryColor.copyWith(fontWeight: FontWeight.bold)),
                          const SizedBox(width: 4),
                          const Icon(Icons.arrow_forward_rounded, size: 16, color: AppColors.primary),
                        ],
                      ),
                    ),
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
