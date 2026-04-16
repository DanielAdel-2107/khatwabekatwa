import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/features/doctor/appointment_details/view_models/doctor_appointment_details_cubit/doctor_appointment_details_cubit.dart';
import 'package:khatwabekatwa/features/doctor/dashboard/models/appointment_model.dart';
import 'package:khatwabekatwa/features/doctor/appointment_details/views/widgets/doctor_appointment_details_body.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_cubit/chat_state.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:custom_quick_alert/custom_quick_alert.dart';

class DoctorAppointmentDetailsScreen extends StatelessWidget {
  final AppointmentModel appointment;

  const DoctorAppointmentDetailsScreen({
    super.key,
    required this.appointment,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => DoctorAppointmentDetailsCubit(appointment)),
        BlocProvider(create: (context) => ChatCubit()),
      ],
      child: BlocListener<ChatCubit, ChatState>(
        listener: (context, state) {
          if (state is ChatCreating) {
            CustomQuickAlert.loading(message: 'Starting chat with patient...');
          } else if (state is ChatCreated) {
            Navigator.pop(context); // Close loading
            Navigator.pushNamed(
              context,
              RouteNames.chatDetailScreen,
              arguments: {
                'chat': state.chat,
                'otherUserName': appointment.patientName,
              },
            );
          } else if (state is ChatError) {
            Navigator.pop(context); // Close loading
            CustomQuickAlert.error(message: state.message);
          }
        },
        child: Scaffold(
          body: const DoctorAppointmentDetailsBody(),
        ),
      ),
    );
  }
}
