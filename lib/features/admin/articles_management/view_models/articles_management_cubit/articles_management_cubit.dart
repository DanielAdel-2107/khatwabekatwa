import 'dart:async';
import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/constants/app_constants.dart';
import 'package:khatwabekatwa/core/network/supabase/storage/upload_file.dart';
import 'package:khatwabekatwa/features/medical_tips/models/tip_model.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'articles_management_state.dart';

class ArticlesManagementCubit extends Cubit<ArticlesManagementState> {
  final SupabaseClient _supabase = getIt<SupabaseClient>();
  StreamSubscription? _articlesSubscription;

  ArticlesManagementCubit() : super(ArticlesManagementInitial());

  void getArticles() {
    if (_supabase.auth.currentUser?.id != AppConstants.adminUid) {
      emit(ArticlesManagementError('Unauthorized: Admin access only.'));
      return;
    }

    emit(ArticlesManagementLoading());
    
    _articlesSubscription?.cancel();
    _articlesSubscription = _supabase
        .from('articles')
        .stream(primaryKey: ['id'])
        .order('created_at', ascending: false)
        .listen((data) {
          final List<TipModel> articles = data
              .map((json) => TipModel.fromJson(json))
              .toList();
          emit(ArticlesManagementLoaded(articles));
        }, onError: (e) {
          emit(ArticlesManagementError('Failed to load articles: ${e.toString()}'));
        });
  }

  Future<void> addArticle({
    required String title,
    required String content,
    required String category,
    required String author,
    required File? imageFile,
    required String readTime,
  }) async {
    if (_supabase.auth.currentUser?.id != AppConstants.adminUid) {
      emit(ArticlesManagementError('Unauthorized: Admin access only.'));
      return;
    }

    emit(ArticlesManagementActionLoading());

    try {
      String? imageUrl;
      
      if (imageFile != null) {
        imageUrl = await uploadFileToSupabaseStorage(
          file: imageFile, 
          pucketName: 'articles',
        );
        
        if (imageUrl == null) {
          emit(ArticlesManagementError('Failed to upload image. Please try again.'));
          return;
        }
      }

      await _supabase.from('articles').insert({
        'title': title,
        'content': content,
        'category': category,
        'author': author,
        'image_url': imageUrl,
        'read_time': readTime,
      });

      emit(ArticlesManagementSuccess('Article added successfully!'));
    } catch (e) {
      emit(ArticlesManagementError('Failed to add article: ${e.toString()}'));
    }
  }

  Future<void> deleteArticle(String articleId) async {
    if (_supabase.auth.currentUser?.id != AppConstants.adminUid) {
      emit(ArticlesManagementError('Unauthorized: Admin access only.'));
      return;
    }

    emit(ArticlesManagementActionLoading());
    try {
      await _supabase.from('articles').delete().eq('id', articleId);
      emit(ArticlesManagementSuccess('Article deleted successfully!'));
    } catch (e) {
      emit(ArticlesManagementError('Failed to delete article: ${e.toString()}'));
    }
  }

  @override
  Future<void> close() {
    _articlesSubscription?.cancel();
    return super.close();
  }
}
