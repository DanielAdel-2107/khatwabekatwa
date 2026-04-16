import 'package:khatwabekatwa/features/profile/models/user_profile_model.dart';

abstract class ProfileState {}

class ProfileInitial extends ProfileState {}

class ProfileLoading extends ProfileState {}

class ProfileLoaded extends ProfileState {
  final UserProfileModel user;
  ProfileLoaded(this.user);
}

class ProfileUpdateSuccess extends ProfileState {
  final UserProfileModel user;
  ProfileUpdateSuccess(this.user);
}

class ProfileError extends ProfileState {
  final String message;
  ProfileError(this.message);
}

class ProfileLoggedOut extends ProfileState {}
