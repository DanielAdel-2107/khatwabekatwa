import 'package:custom_quick_alert/custom_quick_alert.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:khatwabekatwa/features/patient/doctor_profile/views/widgets/doctor_profile_header.dart';
import 'package:khatwabekatwa/features/patient/doctor_profile/views/widgets/doctor_profile_info_card.dart';
import 'package:khatwabekatwa/features/patient/doctor_profile/views/widgets/doctor_profile_details.dart';
import 'package:khatwabekatwa/features/patient/doctor_profile/views/widgets/doctor_profile_actions.dart';
import 'package:khatwabekatwa/features/patient/doctor_profile/view_models/doctor_rating_cubit/doctor_rating_cubit.dart';
import 'package:khatwabekatwa/features/patient/doctor_profile/view_models/doctor_rating_cubit/doctor_rating_state.dart';
import 'package:khatwabekatwa/features/patient/doctor_profile/views/widgets/rating_dialog_body.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_cubit/chat_cubit.dart';
import 'package:khatwabekatwa/features/chat/view_models/chat_cubit/chat_state.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';

class DoctorProfileScreen extends StatefulWidget {
  final DoctorModel doctor;
  final bool isAdmin;

  const DoctorProfileScreen({
    super.key,
    required this.doctor,
    this.isAdmin = false,
  });

  @override
  State<DoctorProfileScreen> createState() => _DoctorProfileScreenState();
}

class _DoctorProfileScreenState extends State<DoctorProfileScreen> {
  late DoctorModel _currentDoctor;

  @override
  void initState() {
    super.initState();
    _currentDoctor = widget.doctor;
  }

  void _showRatingDialog(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (modalContext) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(modalContext).viewInsets.bottom,
          ),
          child: RatingDialogBody(
            onSubmit: (rating, comment) {
              context.read<DoctorRatingCubit>().submitRating(
                    doctorId: widget.doctor.id,
                    rating: rating,
                    comment: comment,
                  );
              Navigator.pop(modalContext);
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => DoctorRatingCubit()),
        BlocProvider(create: (context) => ChatCubit()),
      ],
      child: BlocListener<DoctorRatingCubit, DoctorRatingState>(
        listener: (context, state) {
          if (state is DoctorRatingLoading) {
            CustomQuickAlert.loading(message: 'Submitting your rating...');
          } else if (state is DoctorRatingSuccess) {
            Navigator.pop(context); // Close loading
            CustomQuickAlert.success(
              title: 'Thank You!',
              message: 'Your rating has been submitted successfully.',
            );
            setState(() {
              _currentDoctor = _currentDoctor.copyWith(
                rating: state.newRating,
                reviewCount: state.newReviewCount,
              );
            });
          } else if (state is DoctorRatingError) {
            Navigator.pop(context); // Close loading
            CustomQuickAlert.error(message: state.message);
          }
        },
        child: BlocListener<ChatCubit, ChatState>(
          listener: (context, state) {
            if (state is ChatCreating) {
              CustomQuickAlert.loading(message: 'Starting chat...');
            } else if (state is ChatCreated) {
              Navigator.pop(context); // Close loading
              Navigator.pushNamed(
                context,
                RouteNames.chatDetailScreen,
                arguments: {
                  'chat': state.chat,
                  'otherUserName': 'Dr. ${_currentDoctor.name}',
                },
              );
            } else if (state is ChatError) {
              Navigator.pop(context); // Close loading
              CustomQuickAlert.error(message: state.message);
            }
          },
          child: Builder(
            builder: (context) => Scaffold(
              backgroundColor: AppColors.background,
              body: Stack(
                children: [
                  DoctorProfileHeader(doctor: _currentDoctor),
                  SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Column(
                      children: [
                        SizedBox(height: SizeConfig.height * 0.38),
                        Container(
                          padding: EdgeInsets.all(SizeConfig.width * 0.06),
                          decoration: const BoxDecoration(
                            color: AppColors.background,
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(40),
                              topRight: Radius.circular(40),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              DoctorProfileInfoCard(
                                doctor: _currentDoctor,
                                onRatePressed: () => _showRatingDialog(context),
                                onChatPressed: () {
                                  context.read<ChatCubit>().getOrCreateChat(
                                        patientId: context.read<ChatCubit>().currentUserId ?? '',
                                        doctorId: _currentDoctor.id,
                                      );
                                },
                              ),
                              SizedBox(height: SizeConfig.height * 0.03),
                              DoctorProfileDetails(doctor: _currentDoctor),
                              SizedBox(height: SizeConfig.height * 0.03),
                              SizedBox(height: SizeConfig.height * 0.15),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!widget.isAdmin)
                    DoctorProfileActions(doctor: _currentDoctor),
                  Positioned(
                    top: MediaQuery.of(context).padding.top + 10,
                    left: SizeConfig.width * 0.05,
                    child: GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                            ),
                          ],
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          size: 20,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
