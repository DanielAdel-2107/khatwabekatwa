abstract class DoctorRatingState {}

class DoctorRatingInitial extends DoctorRatingState {}

class DoctorRatingLoading extends DoctorRatingState {}

class DoctorRatingSuccess extends DoctorRatingState {
  final double newRating;
  final int newReviewCount;
  DoctorRatingSuccess(this.newRating, this.newReviewCount);
}

class DoctorRatingError extends DoctorRatingState {
  final String message;
  DoctorRatingError(this.message);
}
