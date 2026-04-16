import 'package:flutter/material.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/views/widgets/complete_doctor_profile_body.dart';
import 'package:khatwabekatwa/features/auth/complete_profile/views/widgets/complete_patient_profile_body.dart';

class CompleteProfileBody extends StatelessWidget {
  final String role;
  const CompleteProfileBody({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return role == 'doctor'
        ? const CompleteDoctorProfileBody()
        : const CompletePatientProfileBody();
  }
}
