
abstract class BookingState {}

class BookingInitial extends BookingState {}

class BookingLoading extends BookingState {}

class BookingSuccess extends BookingState {
  final DateTime selectedDate;
  final String selectedTime;
  final String bookingType; // 'Online' or 'Offline'
  final bool isConfirmed;

  BookingSuccess({
    required this.selectedDate,
    required this.selectedTime,
    required this.bookingType,
    this.isConfirmed = false,
  });
}

class BookingFailure extends BookingState {
  final String message;
  BookingFailure(this.message);
}
