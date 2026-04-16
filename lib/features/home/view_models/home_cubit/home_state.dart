import 'package:khatwabekatwa/features/profile/models/user_profile_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final UserProfileModel user;
  final int currentIndex;
  HomeLoaded(this.user, {this.currentIndex = 0});
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}
