import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/patient/booking/view_models/booking_cubit/booking_cubit.dart';
import 'package:khatwabekatwa/features/patient/booking/view_models/booking_cubit/booking_state.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:khatwabekatwa/features/patient/booking/views/widgets/booking_doctor_summary.dart';
import 'package:khatwabekatwa/features/patient/booking/views/widgets/booking_calendar.dart';
import 'package:khatwabekatwa/features/patient/booking/views/widgets/booking_time_slots.dart';
import 'package:khatwabekatwa/features/patient/booking/views/widgets/booking_type_selector.dart';
import 'package:khatwabekatwa/features/patient/booking/views/widgets/booking_payment_info.dart';
import 'package:khatwabekatwa/features/patient/booking/views/widgets/booking_bottom_bar.dart';
import 'package:khatwabekatwa/core/widgets/loading_widget.dart';

class BookSessionScreen extends StatelessWidget {
  final DoctorModel doctor;
  final String initialType;

  const BookSessionScreen({
    super.key,
    required this.doctor,
    required this.initialType,
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BookingCubit(getIt<SupabaseClient>())..init(initialType),
      child: BlocListener<BookingCubit, BookingState>(
        listener: (context, state) {
          if (state is BookingLoading) {
            LoadingWidget.show(context, message: 'Processing your booking...');
          } else if (state is BookingFailure) {
            LoadingWidget.hide(context);
            CustomQuickAlert.error(message: state.message);
          } else if (state is BookingSuccess && state.isConfirmed) {
            LoadingWidget.hide(context);
            CustomQuickAlert.success(
              message: 'Your appointment has been booked successfully.',
            );
            Future.delayed(const Duration(seconds: 2), () {
              Navigator.pop(context);
            });
          }
        },
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded, color: AppColors.textPrimary),
              onPressed: () => Navigator.pop(context),
            ),
            title: Text('Book Session', style: AppTextStyles.title20BlackW600),
            centerTitle: true,
          ),
          body: BlocBuilder<BookingCubit, BookingState>(
            builder: (context, state) {
              if (state is BookingSuccess) {
                return Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        physics: const BouncingScrollPhysics(),
                        padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Doctor Info Summary
                            BookingDoctorSummary(doctor: doctor),
                            
                            SizedBox(height: SizeConfig.height * 0.03),
                            
                            // Date Selection Calendar
                            BookingCalendar(
                              selectedDate: state.selectedDate,
                              onDateSelected: (date) => context.read<BookingCubit>().updateDate(date),
                            ),
                            
                            SizedBox(height: SizeConfig.height * 0.03),
                            
                            // Time Selection Grid
                            BookingTimeSlots(
                              availableTimes: doctor.availableTimes,
                              selectedTime: state.selectedTime,
                              onTimeSelected: (time) => context.read<BookingCubit>().updateTime(time),
                            ),
                            
                            SizedBox(height: SizeConfig.height * 0.03),
                            
                            // Booking Type Selector (Online/Offline)
                            BookingTypeSelector(
                              currentType: state.bookingType,
                              onTypeSelected: (type) => context.read<BookingCubit>().updateBookingType(type),
                            ),
                            
                            SizedBox(height: SizeConfig.height * 0.03),
                            
                            // Payment Warning Info
                            const BookingPaymentInfo(),
                            
                            SizedBox(height: SizeConfig.height * 0.05),
                          ],
                        ),
                      ),
                    ),
                    
                    // Bottom Confirmation Bar
                    BookingBottomBar(
                      price: doctor.price,
                      onConfirm: () => context.read<BookingCubit>().confirmBooking(doctorId: doctor.id),
                    ),
                  ],
                );
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
        ),
      ),
    );
  }
}
