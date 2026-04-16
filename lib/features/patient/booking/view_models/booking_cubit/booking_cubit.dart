import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/features/patient/booking/view_models/booking_cubit/booking_state.dart';

class BookingCubit extends Cubit<BookingState> {
  final SupabaseClient _supabase;
  
  BookingCubit(this._supabase) : super(BookingInitial());

  DateTime _selectedDate = DateTime.now();
  String _selectedTime = '';
  String _bookingType = 'Online';

  void init(String initialType) {
    _bookingType = initialType;
    _emitSuccess();
  }

  void updateDate(DateTime date) {
    _selectedDate = date;
    _emitSuccess();
  }

  void updateTime(String time) {
    _selectedTime = time;
    _emitSuccess();
  }

  void updateBookingType(String type) {
    _bookingType = type;
    _emitSuccess();
  }

  void _emitSuccess() {
    emit(BookingSuccess(
      selectedDate: _selectedDate,
      selectedTime: _selectedTime,
      bookingType: _bookingType,
    ));
  }

  Future<void> confirmBooking({required String doctorId}) async {
    if (_selectedTime.isEmpty) {
      emit(BookingFailure('Please select a time slot'));
      return;
    }

    final userId = _supabase.auth.currentUser?.id;
    if (userId == null) {
      emit(BookingFailure('You must be logged in to book an appointment'));
      return;
    }

    emit(BookingLoading());

    try {
      // 1. Check if the user has a patient profile (mandatory for foreign key)
      final patientResult = await _supabase
          .from('patients')
          .select('id')
          .eq('id', userId)
          .maybeSingle();

      if (patientResult == null) {
        emit(BookingFailure(
            'Please complete your health profile first before booking.'));
        return;
      }

      // 2. Parse selected time
      final timeParts = _selectedTime.split(' ');
      final hourMin = timeParts[0].split(':');
      int hour = int.parse(hourMin[0]);
      int minute = int.parse(hourMin[1]);
      if (timeParts[1] == 'PM' && hour != 12) hour += 12;
      if (timeParts[1] == 'AM' && hour == 12) hour = 0;

      final appointmentDateTime = DateTime(
        _selectedDate.year,
        _selectedDate.month,
        _selectedDate.day,
        hour,
        minute,
      );

      // 3. Insert appointment
      await _supabase.from('appointments').insert({
        'patient_id': userId,
        'doctor_id': doctorId,
        'appointment_type': _bookingType,
        'appointment_date': appointmentDateTime.toIso8601String(),
        'status': 'pending',
      });

      emit(BookingSuccess(
        selectedDate: _selectedDate,
        selectedTime: _selectedTime,
        bookingType: _bookingType,
        isConfirmed: true,
      ));
    } catch (e) {
      emit(BookingFailure('Error: ${e.toString()}'));
    }
  }
}
