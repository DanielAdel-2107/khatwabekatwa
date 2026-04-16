import 'package:animate_do/animate_do.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/extensions/app_extensions.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/admin/articles_management/view_models/articles_management_cubit/articles_management_cubit.dart';
import 'package:khatwabekatwa/features/admin/articles_management/view_models/articles_management_cubit/articles_management_state.dart';
import 'package:khatwabekatwa/features/admin/articles_management/views/screens/add_article_screen.dart';
import 'package:khatwabekatwa/features/medical_tips/models/tip_model.dart';

class ArticlesListBody extends StatelessWidget {
  const ArticlesListBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ArticlesManagementCubit, ArticlesManagementState>(
      listener: (context, state) {
        if (state is ArticlesManagementActionLoading) {
          CustomQuickAlert.loading();
        } else if (state is ArticlesManagementSuccess) {
          CustomQuickAlert.dismiss();
          if (state.message.contains('deleted')) {
            CustomQuickAlert.success(message: state.message);
          }
        } else if (state is ArticlesManagementError) {
          CustomQuickAlert.dismiss();
          CustomQuickAlert.error(message: state.message);
        }
      },
      builder: (context, state) {
        return SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              Expanded(child: _buildContent(context, state)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.r, 20.r, 20.r, 12.r),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FadeInLeft(
                  child: Text(
                    'Articles',
                    style: AppTextStyles.title28PrimaryBold.copyWith(
                      color: Colors.black87,
                    ),
                  ),
                ),
                FadeInLeft(
                  delay: const Duration(milliseconds: 100),
                  child: Text(
                    'Manage and publish health articles',
                    style: AppTextStyles.title14Grey700,
                  ),
                ),
              ],
            ),
          ),
          FadeInRight(
            child: GestureDetector(
              onTap: () => _openAddArticle(context),
              child: Container(
                padding: EdgeInsets.all(12.r),
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  borderRadius: BorderRadius.circular(14),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withOpacity(0.4),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.add_rounded,
                  color: Colors.white,
                  size: 24,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(BuildContext context, ArticlesManagementState state) {
    if (state is ArticlesManagementLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (state is ArticlesManagementLoaded) {
      if (state.articles.isEmpty) {
        return _buildEmptyState(context);
      }
      return _buildArticlesList(context, state.articles);
    }

    if (state is ArticlesManagementError &&
        state.message.contains('Unauthorized')) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.lock_rounded, size: 60, color: Colors.grey),
            SizedBox(height: 12.r),
            Text(state.message, style: AppTextStyles.title16Black),
          ],
        ),
      );
    }

    // Initial or unknown state
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.article_rounded, size: 60.r, color: Colors.grey[300]),
          SizedBox(height: 12.r),
          Text('No articles found', style: AppTextStyles.title16Black),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.article_outlined, size: 70.r, color: Colors.grey[300]),
          SizedBox(height: 16.r),
          Text('No articles yet', style: AppTextStyles.title18BlackBold),
          SizedBox(height: 8.r),
          Text(
            'Tap + to publish your first article',
            style: AppTextStyles.title14Grey700,
          ),
          SizedBox(height: 24.r),
          ElevatedButton.icon(
            onPressed: () => _openAddArticle(context),
            icon: const Icon(Icons.add),
            label: const Text('Add Article'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24.r, vertical: 12.r),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildArticlesList(BuildContext context, List<TipModel> articles) {
    return ListView.builder(
      padding: EdgeInsets.fromLTRB(20.r, 4.r, 20.r, 30.r),
      itemCount: articles.length,
      itemBuilder: (context, index) {
        final article = articles[index];
        return FadeInUp(
          delay: Duration(milliseconds: index * 60),
          child: _buildArticleCard(context, article),
        );
      },
    );
  }

  Widget _buildArticleCard(BuildContext context, TipModel article) {
    return Container(
      margin: EdgeInsets.only(bottom: 14.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            child: Image.network(
              article.image,
              width: double.infinity,
              height: 150,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => Container(
                height: 150,
                color: Colors.grey[200],
                child: Icon(
                  Icons.image_not_supported_rounded,
                  color: Colors.grey[400],
                  size: 40,
                ),
              ),
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return Container(
                  height: 150,
                  color: Colors.grey[100],
                  child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
                );
              },
            ),
          ),
          // Content
          Padding(
            padding: EdgeInsets.all(14.r),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Category badge + Date
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.r,
                        vertical: 4.r,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        article.category,
                        style: TextStyle(
                          fontSize: 11.sp,
                          color: AppColors.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.access_time_rounded,
                      size: 13,
                      color: Colors.grey[400],
                    ),
                    SizedBox(width: 4.r),
                    Text(article.readTime, style: AppTextStyles.title12Grey),
                  ],
                ),
                SizedBox(height: 8.r),
                // Title
                Text(
                  article.title,
                  style: AppTextStyles.title16BlackBold,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 6.r),
                // Author + Date row with delete button
                Row(
                  children: [
                    Icon(
                      Icons.person_outline_rounded,
                      size: 14,
                      color: Colors.grey[400],
                    ),
                    SizedBox(width: 4.r),
                    Expanded(
                      child: Text(
                        article.author,
                        style: AppTextStyles.title12Grey,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(article.date, style: AppTextStyles.title12Grey),
                    SizedBox(width: 8.r),
                    GestureDetector(
                      onTap: () =>
                          _confirmDelete(context, article.id, article.title),
                      child: Container(
                        padding: EdgeInsets.all(6.r),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Icon(
                          Icons.delete_outline_rounded,
                          color: Colors.red.shade400,
                          size: 18,
                        ),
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

  void _openAddArticle(BuildContext context) {
    final cubit = context.read<ArticlesManagementCubit>();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddArticleScreen(parentCubit: cubit),
      ),
    );
  }

  void _confirmDelete(BuildContext context, String articleId, String title) {
    final cubit = context.read<ArticlesManagementCubit>();
    CustomQuickAlert.warning(
      message: 'Delete "$title"?\nThis cannot be undone.',
      confirmText: 'Delete',
      onConfirm: () {
        cubit.deleteArticle(articleId);
      },
    );
  }
}
