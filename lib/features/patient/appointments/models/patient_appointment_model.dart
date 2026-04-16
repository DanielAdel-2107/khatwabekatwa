import 'package:intl/intl.dart';

enum AppointmentStatus { pending, confirmed, completed, cancelled }

class PatientAppointmentModel {
  final String id;
  final String doctorName;
  final String doctorImage;
  final String doctorSpecialty;
  final DateTime dateTime;
  final String type;
  final AppointmentStatus status;
  final String notes;
  final double pricePaid;

  PatientAppointmentModel({
    required this.id,
    required this.doctorName,
    required this.doctorImage,
    required this.doctorSpecialty,
    required this.dateTime,
    required this.type,
    required this.status,
    required this.notes,
    required this.pricePaid,
  });

  factory PatientAppointmentModel.fromJson(Map<String, dynamic> json) {
    // Handle dateTime from ISO string
    final dateTimeStr = json['appointment_date'] as String;
    final dateTime = DateTime.tryParse(dateTimeStr) ?? DateTime.now();

    // Handle nested doctor data from the JOIN with aliases
    final doctorUserData = json['doctor_info'] as Map<String, dynamic>?;
    
    // The specialty is now nested inside doctors within doctor_info
    String specialty = 'Specialist';
    if (doctorUserData != null && doctorUserData['doctors'] != null) {
      final doctorsData = doctorUserData['doctors'];
      if (doctorsData is List && doctorsData.isNotEmpty) {
        specialty = doctorsData[0]['specialty'] ?? 'Specialist';
      } else if (doctorsData is Map) {
        specialty = doctorsData['specialty'] ?? 'Specialist';
      }
    }

    return PatientAppointmentModel(
      id: json['id']?.toString() ?? '',
      doctorName: doctorUserData?['full_name'] ?? 'Unknown Doctor',
      doctorImage: doctorUserData?['image'] ?? 'https://i.pravatar.cc/150?u=unknown',
      doctorSpecialty: specialty,
      dateTime: dateTime,
      type: json['appointment_type'] ?? 'Consultation',
      status: _mapStatus(json['status'] as String?),
      notes: json['notes'] ?? 'No special notes provided.',
      pricePaid: (json['price_paid'] ?? 0.0).toDouble(),
    );
  }

  static AppointmentStatus _mapStatus(String? status) {
    switch (status?.toLowerCase()) {
      case 'confirmed':
        return AppointmentStatus.confirmed;
      case 'completed':
        return AppointmentStatus.completed;
      case 'cancelled':
        return AppointmentStatus.cancelled;
      default:
        return AppointmentStatus.pending;
    }
  }

  String get formattedDate => DateFormat('EEE, MMM d, yyyy').format(dateTime);
  String get formattedTime => DateFormat('hh:mm a').format(dateTime);
}
