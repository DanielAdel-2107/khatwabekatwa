import 'package:khatwabekatwa/features/medical_tips/models/tip_model.dart';

abstract class ArticlesManagementState {}

class ArticlesManagementInitial extends ArticlesManagementState {}

class ArticlesManagementLoading extends ArticlesManagementState {}

class ArticlesManagementLoaded extends ArticlesManagementState {
  final List<TipModel> articles;
  ArticlesManagementLoaded(this.articles);
}

class ArticlesManagementActionLoading extends ArticlesManagementState {}

class ArticlesManagementSuccess extends ArticlesManagementState {
  final String message;
  ArticlesManagementSuccess(this.message);
}

class ArticlesManagementError extends ArticlesManagementState {
  final String message;
  ArticlesManagementError(this.message);
}
