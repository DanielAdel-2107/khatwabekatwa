

abstract class CompleteProfileState {}

class CompleteProfileInitial extends CompleteProfileState {}

class CompleteProfileLoading extends CompleteProfileState {}

class CompleteProfileSuccess extends CompleteProfileState {}

class CompleteProfileError extends CompleteProfileState {
  final String message;
  CompleteProfileError({required this.message});
}

class LicenseImagePicked extends CompleteProfileState {
  final String? imagePath;
  LicenseImagePicked({this.imagePath});
}

class ProfileImagePicked extends CompleteProfileState {
  final String? imagePath;
  ProfileImagePicked({this.imagePath});
}

class LocationCaptured extends CompleteProfileState {
  final double latitude;
  final double longitude;
  LocationCaptured({required this.latitude, required this.longitude});
}

class LocationSelected extends CompleteProfileState {
  final double latitude;
  final double longitude;
  LocationSelected({required this.latitude, required this.longitude});
}
